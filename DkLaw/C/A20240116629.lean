import DkLaw.Basic
import DkLaw.D.A20200014529
import DkLaw.D.A20220022129
import DkLaw.D.A20250057029
import DkLaw.D.A20260044229
import DkLaw.D.A20260079429

namespace DkLaw.C.A20240116629
open DkLaw

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20200014529", "30", 0⟩, ⟨"§ 6 a, stk. 2", "A20200014529", "30", 0⟩, ⟨"§ 28, stk. 2", "A20200014529", "30", 0⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"§ 23", "A20220022129", "20 a", 0⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 23", "A20250057029", "150 f", 0⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 23", "A20260044229", "79 a", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_A20260079429_0 : List ExtParaRef := [⟨"§ 23", "A20260079429", "66 a", 0⟩]
def expectedExtFaults_A20260079429_0 : List ParaFault := []
theorem ext_verified_A20260079429_0 : checkExtParaRefsTo DkLaw.D.A20260079429.law extRefs_A20260079429_0 = expectedExtFaults_A20260079429_0 := by decide +kernel

end DkLaw.C.A20240116629
