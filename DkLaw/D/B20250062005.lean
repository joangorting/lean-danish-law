import DkLaw.Basic

namespace DkLaw.D.B20250062005
open DkLaw

def law : Law :=
  ⟨"B20250062005", "/eli/lta/2025/620", "BEKH",
   "Bekendtgørelse om udpegning af kompetente myndigheder og digital kommunikation omfattet af NIS 2-loven", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "7", 0⟩, ⟨"§ 2", "20", 2⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 3", "13", 0⟩, ⟨"§ 6", "11", 0⟩, ⟨"§ 9", "10", 0⟩, ⟨"§ 14, stk. 1", "9", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 1", "14", 0⟩, ⟨"§ 14, stk. 1", "16", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 3", "3", 0⟩, ⟨"§ 15, stk. 3", "14", 0⟩, ⟨"§ 16, stk. 1", "14", 1⟩, ⟨"§ 16, stk. 1", "14", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 20", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250062005
