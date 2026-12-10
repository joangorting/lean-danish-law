import DkLaw.Basic

namespace DkLaw.D.B19910017905
open DkLaw

def law : Law :=
  ⟨"B19910017905", "/eli/lta/1991/179", "BEKH",
   "Bekendtgørelse om størrelsen af mindstebeholdninger af mineralolieprodukter i lageråret 1. juli 1991-30. juni 1992", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 5", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19910017905
