import DkLaw.Basic
import DkLaw.D.A20250033129
import DkLaw.D.A20260042729

namespace DkLaw.C.B20190001405
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250033129", "248", 1⟩, ⟨"§ 2, stk. 1", "A20250033129", "250", 1⟩, ⟨"§ 2, stk. 1", "A20250033129", "251", 1⟩, ⟨"§ 2, stk. 1", "A20250033129", "251", 2⟩, ⟨"§ 2, stk. 2", "A20250033129", "237", 1⟩, ⟨"§ 2, stk. 2", "A20250033129", "237", 3⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260042729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260042729", "2", 0⟩]
def expectedExtFaults_A20260042729_0 : List ParaFault := []
theorem ext_verified_A20260042729_0 : checkExtParaRefsTo DkLaw.D.A20260042729.law extRefs_A20260042729_0 = expectedExtFaults_A20260042729_0 := by decide +kernel

end DkLaw.C.B20190001405
