import DkLaw.Basic

namespace DkLaw.D.B20170073505
open DkLaw

def law : Law :=
  ⟨"B20170073505", "/eli/lta/2017/735", "BEKH",
   "Bekendtgørelse om førstegangsregistrering af oplysninger om anvendelses- og udnyttelsesmuligheder i planer og landzonetilladelser", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 3", "35", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 3", "§ 35", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170073505
