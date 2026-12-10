import DkLaw.Basic

namespace DkLaw.D.B20150041405
open DkLaw

def law : Law :=
  ⟨"B20150041405", "/eli/lta/2015/414", "BEKH",
   "Bekendtgørelse om klageadgang i sager om eftergivelse af bøder, offerbidrag, konfiskationsbeløb og sagsomkostninger", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "33", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 33", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150041405
