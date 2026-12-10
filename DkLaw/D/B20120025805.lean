import DkLaw.Basic

namespace DkLaw.D.B20120025805
open DkLaw

def law : Law :=
  ⟨"B20120025805", "/eli/lta/2012/258", "BEKH",
   "Bekendtgørelse for Færøerne om store engagementer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 6, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 12, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 7, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "4", 0⟩, ⟨"§ 1, stk. 3", "11", 6⟩, ⟨"§ 1, stk. 3", "12", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2", "6", 0⟩, ⟨"§ 2", "7", 0⟩, ⟨"§ 2", "4", 0⟩, ⟨"§ 4, stk. 5", "49", 0⟩, ⟨"§ 5", "145", 1⟩, ⟨"§ 5", "145", 0⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 1", "8", 0⟩, ⟨"§ 6, stk. 2", "8", 3⟩, ⟨"§ 6, stk. 3", "8", 1⟩, ⟨"§ 6, stk. 3", "8", 3⟩, ⟨"§ 6, stk. 4", "8", 1⟩, ⟨"§ 6, stk. 4", "8", 3⟩, ⟨"§ 6, stk. 5", "7", 0⟩, ⟨"§ 6, stk. 5", "8", 0⟩, ⟨"§ 8, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 3", "19", 0⟩, ⟨"§ 8, stk. 3", "33", 0⟩, ⟨"§ 8, stk. 4", "7", 1⟩, ⟨"§ 11, stk. 3", "11", 0⟩, ⟨"§ 12, stk. 6", "1", 3⟩, ⟨"§ 12, stk. 6", "3", 0⟩, ⟨"§ 12, stk. 6", "6", 0⟩, ⟨"§ 12, stk. 6", "8", 0⟩, ⟨"§ 13, stk. 1", "3", 0⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 13, stk. 1", "6", 1⟩, ⟨"§ 13, stk. 1", "6", 2⟩, ⟨"§ 13, stk. 1", "6", 3⟩, ⟨"§ 13, stk. 1", "7", 2⟩, ⟨"§ 13, stk. 1", "7", 3⟩, ⟨"§ 13, stk. 1", "7", 4⟩, ⟨"§ 13, stk. 1", "8", 2⟩, ⟨"§ 13, stk. 1", "8", 4⟩, ⟨"§ 13, stk. 1", "8", 5⟩, ⟨"§ 13, stk. 1", "8", 6⟩, ⟨"§ 13, stk. 1", "8", 7⟩, ⟨"§ 13, stk. 1", "9", 0⟩, ⟨"§ 13, stk. 1", "10", 3⟩, ⟨"§ 13, stk. 1", "10", 4⟩, ⟨"§ 13, stk. 1", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 3", "§ 11, stk. 6", "stk_out_of_range"⟩, ⟨"§ 4, stk. 5", "§ 49", "missing_para"⟩, ⟨"§ 5", "§ 145", "missing_para"⟩, ⟨"§ 5", "§ 145", "missing_para"⟩, ⟨"§ 8, stk. 3", "§ 19", "missing_para"⟩, ⟨"§ 8, stk. 3", "§ 33", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120025805
