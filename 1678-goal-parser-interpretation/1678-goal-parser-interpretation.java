class Solution {
    public String interpret(String command) {
        String goalParser1=command.replace("()" , "o");
        String goalParser2= goalParser1.replace("(al)" , "al");
        return goalParser2;
    }
}