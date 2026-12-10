import DkLaw.Basic

namespace DkLaw.D.B20100061105
open DkLaw

def law : Law :=
  ⟨"B20100061105", "/eli/lta/2010/611", "BEKH",
   "Bekendtgørelse om satser pr. 1. januar 2010 i henhold til anordning om ikrafttræden af lov om arbejdsskadesikring i Grønland", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "30", 1⟩, ⟨"§ 1", "30", 2⟩, ⟨"§ 4, stk. 5", "23", 3⟩, ⟨"§ 4, stk. 5", "23", 4⟩, ⟨"§ 5, stk. 3", "32", 2⟩, ⟨"§ 5, stk. 4", "40", 1⟩, ⟨"§ 5, stk. 5", "38", 3⟩, ⟨"§ 5, stk. 5", "38", 4⟩, ⟨"§ 6, stk. 3", "27", 2⟩, ⟨"§ 6, stk. 4", "36", 1⟩, ⟨"§ 6, stk. 5", "34", 3⟩, ⟨"§ 8, stk. 3", "55", 0⟩, ⟨"§ 8, stk. 3", "59", 1⟩, ⟨"§ 12", "67", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 30", "missing_para"⟩, ⟨"§ 1", "§ 30", "missing_para"⟩, ⟨"§ 4, stk. 5", "§ 23", "missing_para"⟩, ⟨"§ 4, stk. 5", "§ 23", "missing_para"⟩, ⟨"§ 5, stk. 3", "§ 32", "missing_para"⟩, ⟨"§ 5, stk. 4", "§ 40", "missing_para"⟩, ⟨"§ 5, stk. 5", "§ 38", "missing_para"⟩, ⟨"§ 5, stk. 5", "§ 38", "missing_para"⟩, ⟨"§ 6, stk. 3", "§ 27", "missing_para"⟩, ⟨"§ 6, stk. 4", "§ 36", "missing_para"⟩, ⟨"§ 6, stk. 5", "§ 34", "missing_para"⟩, ⟨"§ 8, stk. 3", "§ 55", "missing_para"⟩, ⟨"§ 8, stk. 3", "§ 59", "missing_para"⟩, ⟨"§ 12", "§ 67", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100061105
