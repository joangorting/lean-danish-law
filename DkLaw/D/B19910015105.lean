import DkLaw.Basic

namespace DkLaw.D.B19910015105
open DkLaw

def law : Law :=
  ⟨"B19910015105", "/eli/lta/1991/151", "BEKH",
   "Bekendtgørelse om tiltræden af rådgivende sagkyndige m.v. ved jordbrugskommissionerne", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19910015105
