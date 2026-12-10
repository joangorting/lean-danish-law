import DkLaw.Basic

namespace DkLaw.D.B20250118505
open DkLaw

def law : Law :=
  ⟨"B20250118505", "/eli/lta/2025/1185", "BEKH",
   "Bekendtgørelse om distributionsselskabers planer for det fremtidige behov for distributionskapacitet og systemudvikling m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 6, stk. 4", "7", 5⟩, ⟨"§ 8, stk. 2", "14", 0⟩, ⟨"§ 10, stk. 1", "2", 5⟩, ⟨"§ 10, stk. 2", "6", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 1", "2", 0⟩, ⟨"§ 11, stk. 1", "6", 0⟩, ⟨"§ 11, stk. 1", "7", 1⟩, ⟨"§ 11, stk. 1", "7", 2⟩, ⟨"§ 11, stk. 1", "8", 2⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 4", "11", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8, stk. 2", "§ 14", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250118505
