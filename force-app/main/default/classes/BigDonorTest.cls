/**
 * Created by slawomirgolabek on 25/01/2025.
 */

@IsTest
private class BigDonorTest {
    @IsTest
    static void testConstructorPositive() {
        BigDonor donor = new BigDonor('John');
        donor.DonationAmount = 5;
        donor.dType = DonorType.ORG;
        System.assertEquals(donor.Name, 'John');
    }

}