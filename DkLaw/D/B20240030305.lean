import DkLaw.Basic

namespace DkLaw.D.B20240030305
open DkLaw

def law : Law :=
  ⟨"B20240030305", "/eli/lta/2024/303", "BEKH",
   "Bekendtgørelse om undtagelse af efterregulering af udgifter målrettet indsatsen vedrørende COVID-19 fra udgiftslofterne", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "21", 0⟩, ⟨"§ 1", "28", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 21", "missing_para"⟩, ⟨"§ 1", "§ 28", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240030305
