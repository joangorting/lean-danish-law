import DkLaw.Basic

namespace DkLaw.D.B20220112203
open DkLaw

def law : Law :=
  ⟨"B20220112203", "/eli/lta/2022/1122", "ANDH",
   "Anordning om ophævelse af dele af sølov nr. 56 af 1. april 1892, jf. lovbekendtgørelse nr. 141 af 1. april 1985", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "300", 0⟩, ⟨"§ 1", "313", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 300", "missing_para"⟩, ⟨"§ 1", "§ 313", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220112203
