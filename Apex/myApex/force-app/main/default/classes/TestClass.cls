public class TestClass {
	public static integer totalRuns= 0;
    public integer matchScore=0;
    
    public static void totalScore(){
        //matchScore = 100;
        //system.debug(matchScore);
    }
    
    public void totalScore2(integer current){
        matchScore = current;
        totalRuns += current;
        system.debug('Match Score is '+ matchScore);
        system.debug('Total score is '+ totalRuns);

    }
}