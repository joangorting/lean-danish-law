import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260098229

namespace DkLaw.C.B20240060805
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260064129", "108", 0⟩, ⟨"§ 6, stk. 2", "A20260064129", "148", 0⟩, ⟨"§ 10, stk. 2", "A20260064129", "135 a", 0⟩, ⟨"§ 18", "A20260064129", "196", 3⟩, ⟨"Indledning (hjemmel)", "A20260064129", "196", 2⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260064229", "43", 3⟩, ⟨"§ 6, stk. 2", "A20260064229", "156", 0⟩, ⟨"§ 18", "A20260064229", "214", 4⟩, ⟨"Indledning (hjemmel)", "A20260064229", "214", 3⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "78", 0⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20240060805
