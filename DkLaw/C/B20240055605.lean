import DkLaw.Basic
import DkLaw.D.A20240023029
import DkLaw.D.A20250032129
import DkLaw.D.A20250033129
import DkLaw.D.A20260063929

namespace DkLaw.C.B20240055605
open DkLaw

def extRefs_A20240023029_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20240023029", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20240023029", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20240023029", "7", 3⟩]
def expectedExtFaults_A20240023029_0 : List ParaFault := []
theorem ext_verified_A20240023029_0 : checkExtParaRefsTo DkLaw.D.A20240023029.law extRefs_A20240023029_0 = expectedExtFaults_A20240023029_0 := by decide +kernel

def extRefs_A20250032129_0 : List ExtParaRef := [⟨"§ 3, stk. 5", "A20250032129", "1", 1⟩]
def expectedExtFaults_A20250032129_0 : List ParaFault := []
theorem ext_verified_A20250032129_0 : checkExtParaRefsTo DkLaw.D.A20250032129.law extRefs_A20250032129_0 = expectedExtFaults_A20250032129_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 3, stk. 5", "A20250033129", "1", 1⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260063929_0 : List ExtParaRef := [⟨"§ 3, stk. 5", "A20260063929", "1", 1⟩]
def expectedExtFaults_A20260063929_0 : List ParaFault := []
theorem ext_verified_A20260063929_0 : checkExtParaRefsTo DkLaw.D.A20260063929.law extRefs_A20260063929_0 = expectedExtFaults_A20260063929_0 := by decide +kernel

end DkLaw.C.B20240055605
