import DkLaw.Basic

namespace DkLaw.D.B20220017505
open DkLaw

def law : Law :=
  ⟨"B20220017505", "/eli/lta/2022/175", "BEKH",
   "Bekendtgørelse om anvendelse af sikringsmidler i kriminalforsorgens institutioner", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "10", 0⟩, ⟨"§ 3, stk. 2", "10", 2⟩, ⟨"§ 3, stk. 2", "10", 3⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 11", "10", 1⟩, ⟨"§ 11", "6", 2⟩, ⟨"§ 11", "7", 0⟩, ⟨"§ 11", "13", 0⟩, ⟨"§ 14, stk. 1", "17", 1⟩, ⟨"§ 14, stk. 1", "17", 2⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 3", "14", 0⟩, ⟨"§ 16, stk. 2", "14", 0⟩, ⟨"§ 16, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 2", "15", 2⟩, ⟨"§ 17, stk. 1", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220017505
