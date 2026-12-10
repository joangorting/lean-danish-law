import DkLaw.Basic
import DkLaw.D.A20260066729
import DkLaw.D.A20260068029

namespace DkLaw.C.B20240054305
open DkLaw

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 2", "A20260066729", "5", 0⟩, ⟨"§ 2", "A20260066729", "41", 0⟩, ⟨"§ 2", "A20260066729", "15", 0⟩, ⟨"§ 4, stk. 3", "A20260066729", "15", 4⟩, ⟨"§ 6, stk. 2", "A20260066729", "15", 0⟩, ⟨"§ 6, stk. 2", "A20260066729", "15", 6⟩, ⟨"§ 6, stk. 6", "A20260066729", "15", 7⟩, ⟨"§ 7, stk. 1", "A20260066729", "41", 0⟩, ⟨"§ 7, stk. 2", "A20260066729", "15", 3⟩, ⟨"Indledning (hjemmel)", "A20260066729", "15", 5⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 2", "A20260068029", "68", 2⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20240054305
