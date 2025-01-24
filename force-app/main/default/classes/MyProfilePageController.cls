/**
 * An apex class that keeps updates of a portal user in sync with its corresponding contact.
   Guest users are never able to access this page.
 */
public with sharing class MyProfilePageController {
    private User user;
    private Boolean isEdit = false;

    public User getUser() {
        return user;
    }

    public MyProfilePageController() {
        user = [
            SELECT
                Id,
                Email,
                Username,
                UserType,
                CommunityNickname,
                TimeZoneSidKey,
                LanguageLocaleKey,
                FirstName,
                LastName,
                Phone,
                Title,
                Street,
                City,
                Country,
                PostalCode,
                State,
                LocaleSidKey,
                MobilePhone,
                Extension,
                Fax,
                Contact.Email
            FROM User
            WHERE Id = :UserInfo.getUserId()
        ];
        // guest users should never be able to access this page
        if (user.UserType == 'GUEST') {
            throw new NoAccessException();
        }
    }

    public Boolean getIsEdit() {
        return isEdit;
    }

    public void edit() {
        isEdit=true;
    }

    public void save() {
        if (user.Contact != null) {
            setContactFields(user.Contact, user);
        }
        try {
            update user;
            if (user.Contact != null) {
                update user.Contact;
            }
            isEdit=false;
        } catch(DmlException e) {
            ApexPages.addMessages(e);
        }
    }

    public PageReference changePassword() {
        return Page.ChangePassword;
    }

    public void cancel() {
        isEdit=false;
        user = [
            SELECT
                Id,
                Email,
                Username,
                CommunityNickname,
                TimeZoneSidKey,
                LanguageLocaleKey,
                FirstName,
                LastName,
                Phone,
                Title,
                Street,
                City,
                Country,
                PostalCode,
                State,
                LocaleSidKey,
                MobilePhone,
                Extension,
                Fax,
                Contact.Email
            FROM User
            WHERE Id = :UserInfo.getUserId()
        ];
    }

    public static void setContactFields(Contact c, User u) {
        c.Title = u.Title;
        c.FirstName = u.FirstName;
        c.LastName = u.LastName;
        c.Email = u.Email;
        c.Phone = u.Phone;
        c.MobilePhone = u.MobilePhone;
        c.Fax = u.Fax;
        c.MailingStreet = u.Street;
        c.MailingCity = u.City;
        c.MailingState = u.State;
        c.MailingPostalCode = u.PostalCode;
        c.MailingCountry = u.Country;
    }
}