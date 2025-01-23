/**
 * Created by Slawek on 10.07.2016.
 */

    global class PaymentSchedulerFirstHalfOfMonth implements Schedulable {
        global void execute(SchedulableContext SC) {
           try { 
               insert PaymentSchedulerServices.makePayments(PaymentSchedulerServices.countPayment(date.today().toStartOfMonth(),date.today().toStartOfMonth().addDays(14)),date.today().toStartOfMonth(),date.today().toStartOfMonth().addDays(14));
           } catch(exception e) {}
        }
    }