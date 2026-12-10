import DkLaw.Basic

namespace DkLaw.D.B20220028505
open DkLaw

def law : Law :=
  ⟨"B20220028505", "/eli/lta/2022/285", "BEKH",
   "Bekendtgørelse om støtteberettigelse, regnskab, revision og kontrol m.v. i forbindelse med udbetaling af tilskud fra Den Europæiske Regionalfond, Den Europæiske Socialfond Plus og Fonden for Retfærdig", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 6, []⟩ (.node .leaf "17" ⟨"active", 6, []⟩ .leaf))) "18" ⟨"active", 7, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ (.node .leaf "21" ⟨"active", 6, []⟩ .leaf)) "22" ⟨"active", 5, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 5, []⟩ .leaf)))) "26" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 4, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 3, []⟩ (.node (.node .leaf "31" ⟨"active", 3, []⟩ .leaf) "32" ⟨"active", 3, []⟩ (.node .leaf "33" ⟨"active", 2, []⟩ .leaf))) "34" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "35" ⟨"active", 2, []⟩ .leaf) "36" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "1", 2⟩, ⟨"§ 4, stk. 1", "10", 0⟩, ⟨"§ 4, stk. 2", "10", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5", "17", 0⟩, ⟨"§ 5", "18", 0⟩, ⟨"§ 5", "21", 0⟩, ⟨"§ 8, stk. 3", "7", 2⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 10, stk. 2", "23", 2⟩, ⟨"§ 10, stk. 2", "32", 3⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 16, stk. 5", "5", 0⟩, ⟨"§ 16, stk. 6", "10", 0⟩, ⟨"§ 17, stk. 1", "18", 0⟩, ⟨"§ 17, stk. 1", "21", 0⟩, ⟨"§ 17, stk. 1", "22", 0⟩, ⟨"§ 17, stk. 3", "28", 0⟩, ⟨"§ 18, stk. 4", "24", 0⟩, ⟨"§ 18, stk. 4", "28", 0⟩, ⟨"§ 19", "32", 0⟩, ⟨"§ 21, stk. 2", "10", 2⟩, ⟨"§ 21, stk. 2", "11", 0⟩, ⟨"§ 21, stk. 5", "21", 4⟩, ⟨"§ 21, stk. 6", "28", 0⟩, ⟨"§ 22, stk. 1", "8", 1⟩, ⟨"§ 24, stk. 1", "25", 0⟩, ⟨"§ 25, stk. 1", "16", 4⟩, ⟨"§ 27, stk. 1", "35", 2⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 27, stk. 3", "27", 1⟩, ⟨"§ 27, stk. 3", "27", 2⟩, ⟨"§ 28, stk. 1", "21", 0⟩, ⟨"§ 28, stk. 2", "29", 0⟩, ⟨"§ 28, stk. 2", "28", 3⟩, ⟨"§ 28, stk. 3", "5", 0⟩, ⟨"§ 29, stk. 1", "25", 0⟩, ⟨"§ 29, stk. 1", "16", 4⟩, ⟨"§ 29, stk. 2", "22", 4⟩, ⟨"§ 29, stk. 3", "5", 0⟩, ⟨"§ 32, stk. 1", "8", 1⟩, ⟨"§ 32, stk. 1", "5", 0⟩, ⟨"§ 32, stk. 2", "8", 1⟩, ⟨"§ 34, stk. 3", "34", 2⟩, ⟨"§ 35, stk. 2", "33", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220028505
