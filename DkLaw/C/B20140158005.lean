import DkLaw.Basic
import DkLaw.D.A20200135029
import DkLaw.D.A20260064129
import DkLaw.D.A20260097029

namespace DkLaw.C.B20140158005
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"§ 19, stk. 2", "A20200135029", "69 a", 2⟩, ⟨"§ 25", "A20200135029", "93", 0⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20260064129", "107", 0⟩, ⟨"§ 5, stk. 3", "A20260064129", "108", 0⟩, ⟨"§ 5, stk. 3", "A20260064129", "192", 0⟩, ⟨"§ 11, stk. 3", "A20260064129", "109", 0⟩, ⟨"§ 11, stk. 3", "A20260064129", "110", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 5, stk. 3", "A20260064129 § 192", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 10, stk. 1", "A20260097029", "31", 3⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20140158005
