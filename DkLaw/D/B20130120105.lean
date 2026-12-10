import DkLaw.Basic

namespace DkLaw.D.B20130120105
open DkLaw

def law : Law :=
  ⟨"B20130120105", "/eli/lta/2013/1201", "BEKH",
   "Bekendtgørelse om tilladelse til frikommuneforsøg i medfør af lov om planlægning", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "5 p", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 5 p", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130120105
