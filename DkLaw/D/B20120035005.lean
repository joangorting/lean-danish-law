import DkLaw.Basic

namespace DkLaw.D.B20120035005
open DkLaw

def law : Law :=
  ⟨"B20120035005", "/eli/lta/2012/350", "BEKH",
   "Bekendtgørelse om undtagelse fra forbud mod forskelsbehandling på grund af alder og handicap", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 8", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120035005
