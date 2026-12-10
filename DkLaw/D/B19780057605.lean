import DkLaw.Basic

namespace DkLaw.D.B19780057605
open DkLaw

def law : Law :=
  ⟨"B19780057605", "/eli/lta/1978/576", "BEKH",
   "Bekendtgørelse om erhvervelse af dansk indfødsret ved afgivelse af erklæring.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "2", 0⟩, ⟨"§ 2", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 5", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19780057605
