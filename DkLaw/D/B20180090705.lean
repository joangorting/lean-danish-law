import DkLaw.Basic

namespace DkLaw.D.B20180090705
open DkLaw

def law : Law :=
  ⟨"B20180090705", "/eli/lta/2018/907", "BEKH",
   "Bekendtgørelse om politiets opgaver ved tvangsindlæggelse samt tilbageholdelse og tilbageførsel i forbindelse med somatisk behandling af varigt inhabile", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "10", 4⟩, ⟨"§ 6, stk. 3", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 10, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180090705
