import DkLaw.Basic

namespace DkLaw.D.B20240078305
open DkLaw

def law : Law :=
  ⟨"B20240078305", "/eli/lta/2024/783", "BEKH",
   "Bekendtgørelse for Færøerne om kriminalforsorgens reaktioner ved overtrædelse af vilkår fastsat ved prøveløsladelse, betinget dom m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "79 b", 0⟩, ⟨"§ 3, stk. 2", "7", 0⟩, ⟨"§ 3, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 2", "7", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "2", 1⟩, ⟨"§ 8, stk. 3", "2", 1⟩, ⟨"§ 8, stk. 3", "21", 2⟩, ⟨"§ 8, stk. 3", "21", 3⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 2", "6", 2⟩, ⟨"§ 9, stk. 3", "8", 1⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 2", "15", 0⟩, ⟨"§ 11, stk. 2", "16", 0⟩, ⟨"§ 11, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 2", "15", 0⟩, ⟨"§ 12, stk. 2", "16", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13", "15", 0⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 18, stk. 4", "18", 3⟩, ⟨"§ 20", "18", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 79 b", "missing_para"⟩, ⟨"§ 9, stk. 2", "§ 6, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240078305
