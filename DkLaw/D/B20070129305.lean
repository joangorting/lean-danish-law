import DkLaw.Basic

namespace DkLaw.D.B20070129305
open DkLaw

def law : Law :=
  ⟨"B20070129305", "/eli/lta/2007/1293", "BEKH",
   "Bekendtgørelse om satser pr. 1. januar 2008 i henhold til anordning om ikrafttræden af lov om sikring mod følger af arbejdsskade i Grønland", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "47", 2⟩, ⟨"§ 1", "47", 1⟩, ⟨"§ 6, stk. 1", "47", 3⟩, ⟨"§ 6, stk. 2", "47", 3⟩, ⟨"§ 6, stk. 4", "40", 1⟩, ⟨"§ 6, stk. 5", "38", 3⟩, ⟨"§ 7, stk. 1", "44", 3⟩, ⟨"§ 7, stk. 2", "44", 3⟩, ⟨"§ 7, stk. 4", "36", 1⟩, ⟨"§ 7, stk. 5", "34", 3⟩, ⟨"§ 9, stk. 1", "44 b", 1⟩, ⟨"§ 9, stk. 2", "44 a", 2⟩, ⟨"§ 9, stk. 3", "55", 0⟩, ⟨"§ 9, stk. 3", "59", 1⟩, ⟨"§ 11", "1", 0⟩, ⟨"§ 11", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 47", "missing_para"⟩, ⟨"§ 1", "§ 47", "missing_para"⟩, ⟨"§ 6, stk. 1", "§ 47", "missing_para"⟩, ⟨"§ 6, stk. 2", "§ 47", "missing_para"⟩, ⟨"§ 6, stk. 4", "§ 40", "missing_para"⟩, ⟨"§ 6, stk. 5", "§ 38", "missing_para"⟩, ⟨"§ 7, stk. 1", "§ 44", "missing_para"⟩, ⟨"§ 7, stk. 2", "§ 44", "missing_para"⟩, ⟨"§ 7, stk. 4", "§ 36", "missing_para"⟩, ⟨"§ 7, stk. 5", "§ 34", "missing_para"⟩, ⟨"§ 9, stk. 1", "§ 44 b", "missing_para"⟩, ⟨"§ 9, stk. 2", "§ 44 a", "missing_para"⟩, ⟨"§ 9, stk. 3", "§ 55", "missing_para"⟩, ⟨"§ 9, stk. 3", "§ 59", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070129305
