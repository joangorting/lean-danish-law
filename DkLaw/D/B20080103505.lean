import DkLaw.Basic

namespace DkLaw.D.B20080103505
open DkLaw

def law : Law :=
  ⟨"B20080103505", "/eli/lta/2008/1035", "BEKH",
   "Bekendtgørelse om satser pr. 1. januar 2009 i henhold til anordning om ikrafttræden af lov om arbejdsskadesikring i Grønland", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "30", 1⟩, ⟨"§ 1", "30", 2⟩, ⟨"§ 4, stk. 4", "40", 1⟩, ⟨"§ 4, stk. 5", "38", 3⟩, ⟨"§ 4, stk. 5", "38", 4⟩, ⟨"§ 5, stk. 3", "19", 2⟩, ⟨"§ 5, stk. 4", "36", 1⟩, ⟨"§ 5, stk. 5", "34", 3⟩, ⟨"§ 7, stk. 3", "55", 0⟩, ⟨"§ 7, stk. 3", "59", 1⟩, ⟨"§ 11", "67", 0⟩, ⟨"§ 11", "6", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 30", "missing_para"⟩, ⟨"§ 1", "§ 30", "missing_para"⟩, ⟨"§ 4, stk. 4", "§ 40", "missing_para"⟩, ⟨"§ 4, stk. 5", "§ 38", "missing_para"⟩, ⟨"§ 4, stk. 5", "§ 38", "missing_para"⟩, ⟨"§ 5, stk. 3", "§ 19", "missing_para"⟩, ⟨"§ 5, stk. 4", "§ 36", "missing_para"⟩, ⟨"§ 5, stk. 5", "§ 34", "missing_para"⟩, ⟨"§ 7, stk. 3", "§ 55", "missing_para"⟩, ⟨"§ 7, stk. 3", "§ 59", "missing_para"⟩, ⟨"§ 11", "§ 67", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080103505
