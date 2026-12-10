import DkLaw.Basic

namespace DkLaw.D.B20170019905
open DkLaw

def law : Law :=
  ⟨"B20170019905", "/eli/lta/2017/199", "BEKH",
   "Bekendtgørelse for Færøerne af York-Antwerpen reglerne af 1990", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "461", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 461", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170019905
