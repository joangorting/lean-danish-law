import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20250020629
import DkLaw.D.A20250033129

namespace DkLaw.C.A20140128430
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 16, stk. 1", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 25, stk. 2", "A20250020629", "1", 2⟩, ⟨"§ 25, stk. 2", "A20250020629", "1", 3⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 27", "A20250033129", "217", 0⟩, ⟨"§ 27", "A20250033129", "224", 0⟩, ⟨"§ 27", "A20250033129", "230", 0⟩, ⟨"§ 27", "A20250033129", "235", 0⟩, ⟨"§ 28, stk. 3", "A20250033129", "226", 0⟩, ⟨"§ 28, stk. 3", "A20250033129", "229", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

end DkLaw.C.A20140128430
