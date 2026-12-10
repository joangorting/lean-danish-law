import DkLaw.Basic

namespace DkLaw.D.B19800019005
open DkLaw

def law : Law :=
  ⟨"B19800019005", "/eli/lta/1980/190", "BEKH",
   "Bekendtgørelse om inddragelse af Rejsby å vest for slusen til station 14.00 under de for ferske vande gældende retsregler", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 2", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19800019005
