import DkLaw.Basic

namespace DkLaw.D.A20090046330
open DkLaw

def law : Law :=
  ⟨"A20090046330", "/eli/lta/2009/463", "LOVH",
   "Lov om visse personalemæssige spørgsmål i forbindelse med Grønlands Selvstyres overtagelse af sagsområder", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20090046330
