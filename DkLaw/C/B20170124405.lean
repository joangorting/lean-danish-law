import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260068029

namespace DkLaw.C.B20170124405
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260064129", "109", 0⟩, ⟨"§ 2, stk. 2", "A20260064129", "110", 0⟩, ⟨"Indledning (hjemmel)", "A20260064129", "163", 3⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260068029", "9", 0⟩, ⟨"§ 4, stk. 1", "A20260068029", "9 b", 0⟩, ⟨"§ 5, stk. 1", "A20260068029", "9", 0⟩, ⟨"§ 5, stk. 1", "A20260068029", "9 b", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20170124405
