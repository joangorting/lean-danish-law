import DkLaw.Basic

namespace DkLaw.D.B20200067505
open DkLaw

def law : Law :=
  ⟨"B20200067505", "/eli/lta/2020/675", "BEKH",
   "Bekendtgørelse om pensionskassevirksomhed og det tekniske grundlag m.v. for firmapensionskasser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 5, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 6, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "3", 1⟩, ⟨"§ 2, stk. 4", "3", 2⟩, ⟨"§ 2, stk. 4", "3", 3⟩, ⟨"§ 2, stk. 4", "3", 4⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 6", "4", 6⟩, ⟨"§ 3, stk. 6", "3", 5⟩, ⟨"§ 4, stk. 2", "2", 5⟩, ⟨"§ 5, stk. 1", "2", 4⟩, ⟨"§ 5, stk. 1", "3", 6⟩, ⟨"§ 6, stk. 1", "2", 5⟩, ⟨"§ 6, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "7", 1⟩, ⟨"§ 6, stk. 3", "2", 5⟩, ⟨"§ 7, stk. 2", "3", 0⟩, ⟨"§ 8, stk. 1", "12", 0⟩, ⟨"§ 8, stk. 1", "14", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 1", "12", 5⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 12, stk. 5", "12", 1⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 2", "12", 0⟩, ⟨"§ 14", "12", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 14", "8", 0⟩, ⟨"§ 14", "9", 0⟩, ⟨"§ 16, stk. 1", "9", 0⟩, ⟨"§ 16, stk. 1", "10", 0⟩, ⟨"§ 16, stk. 2", "12", 0⟩, ⟨"§ 16, stk. 2", "13", 0⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 17", "10", 0⟩, ⟨"§ 18, stk. 1", "4", 0⟩, ⟨"§ 19, stk. 2", "10", 0⟩, ⟨"§ 21, stk. 1", "2", 0⟩, ⟨"§ 21, stk. 1", "3", 0⟩, ⟨"§ 21, stk. 1", "5", 1⟩, ⟨"§ 21, stk. 1", "6", 0⟩, ⟨"§ 21, stk. 1", "7", 1⟩, ⟨"§ 21, stk. 1", "7", 2⟩, ⟨"§ 21, stk. 1", "8", 0⟩, ⟨"§ 21, stk. 1", "9", 0⟩, ⟨"§ 21, stk. 1", "13", 0⟩, ⟨"§ 21, stk. 1", "15", 0⟩, ⟨"§ 21, stk. 1", "16", 1⟩, ⟨"§ 21, stk. 1", "16", 2⟩, ⟨"§ 21, stk. 1", "16", 4⟩, ⟨"§ 21, stk. 1", "17", 0⟩, ⟨"§ 21, stk. 1", "20", 0⟩, ⟨"§ 21, stk. 1", "23", 0⟩, ⟨"§ 23", "14", 0⟩, ⟨"§ 23", "12", 0⟩, ⟨"§ 23", "13", 0⟩, ⟨"§ 23", "16", 2⟩, ⟨"§ 23", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 6", "§ 4, stk. 6", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200067505
