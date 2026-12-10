import DkLaw.Basic

namespace DkLaw.D.B20250042105
open DkLaw

def law : Law :=
  ⟨"B20250042105", "/eli/lta/2025/421", "BEKH",
   "Bekendtgørelse om den nationale videns- og specialrådgivningsorganisation (VISO) i Social- og Boligstyrelsen", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf)) "19" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 10, stk. 5", "10", 2⟩, ⟨"§ 10, stk. 5", "10", 3⟩, ⟨"§ 10, stk. 5", "10", 4⟩, ⟨"§ 12, stk. 1", "171 d", 1⟩, ⟨"§ 12, stk. 1", "171 d", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 1", "18", 2⟩, ⟨"§ 18, stk. 1", "18", 3⟩, ⟨"§ 22, stk. 1", "20", 0⟩, ⟨"§ 24, stk. 1", "3", 0⟩, ⟨"§ 24, stk. 1", "4", 0⟩, ⟨"§ 24, stk. 1", "5", 0⟩, ⟨"§ 24, stk. 2", "6", 0⟩, ⟨"§ 25, stk. 1", "7", 0⟩, ⟨"§ 25, stk. 2", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 12, stk. 1", "§ 171 d", "missing_para"⟩, ⟨"§ 12, stk. 1", "§ 171 d", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250042105
