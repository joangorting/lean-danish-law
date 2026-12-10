import DkLaw.Basic
import DkLaw.D.A20240001229
import DkLaw.D.A20240104029
import DkLaw.D.A20250117629
import DkLaw.D.A20260098429

namespace DkLaw.C.A20230050230
open DkLaw

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20240001229", "2", 0⟩, ⟨"§ 6, stk. 2", "A20240001229", "2", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 6, stk. 4", "A20240104029", "7", 1⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250117629_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250117629", "33", 1⟩]
def expectedExtFaults_A20250117629_0 : List ParaFault := []
theorem ext_verified_A20250117629_0 : checkExtParaRefsTo DkLaw.D.A20250117629.law extRefs_A20250117629_0 = expectedExtFaults_A20250117629_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 2", "A20260098429", "1", 0⟩, ⟨"§ 2", "A20260098429", "2", 1⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20230050230
