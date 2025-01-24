/**
 * Created by Slawek on 10.07.2016.
 */

    global class PaymentSchedulerSecondPartOfMonth implements Schedulable {
        global void execute(SchedulableContext SC) {
           try { 
               insert PaymentSchedulerServices.makePayments(PaymentSchedulerServices.countPayment(Date.today().toStartOfMonth().addDays(14),date.today().toStartOfMonth().addMonths(1).addDays(-1)),date.today().toStartOfMonth().addDays(14),date.today().toStartOfMonth().addMonths(1).addDays(-1));
           } catch(Exception e) {}
        }
    }