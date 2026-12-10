import DkLaw.Basic
import DkLaw.D.A20220022129
import DkLaw.D.A20240116129
import DkLaw.D.A20240116629
import DkLaw.D.A20250057029
import DkLaw.D.A20260044229
import DkLaw.D.A20260064129
import DkLaw.D.A20260079429

namespace DkLaw.C.A20210163229
open DkLaw

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"§ 24", "A20220022129", "20 a", 0⟩, ⟨"§ 26, stk. 1", "A20220022129", "20 a", 1⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

def extRefs_A20240116129_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20240116129", "2", 0⟩]
def expectedExtFaults_A20240116129_0 : List ParaFault := []
theorem ext_verified_A20240116129_0 : checkExtParaRefsTo DkLaw.D.A20240116129.law extRefs_A20240116129_0 = expectedExtFaults_A20240116129_0 := by decide +kernel

def extRefs_A20240116629_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20240116629", "2", 0⟩]
def expectedExtFaults_A20240116629_0 : List ParaFault := []
theorem ext_verified_A20240116629_0 : checkExtParaRefsTo DkLaw.D.A20240116629.law extRefs_A20240116629_0 = expectedExtFaults_A20240116629_0 := by decide +kernel

def extRefs_A20250057029_0 : List ExtParaRef := [⟨"§ 26, stk. 1", "A20250057029", "150 f", 1⟩]
def expectedExtFaults_A20250057029_0 : List ParaFault := []
theorem ext_verified_A20250057029_0 : checkExtParaRefsTo DkLaw.D.A20250057029.law extRefs_A20250057029_0 = expectedExtFaults_A20250057029_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 24", "A20260044229", "79 a", 0⟩, ⟨"§ 26, stk. 1", "A20260044229", "79 a", 1⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20260064129", "24", 0⟩, ⟨"§ 15, stk. 1", "A20260064129", "25", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 15, stk. 1", "A20260064129 § 24", "missing_para"⟩, ⟨"§ 15, stk. 1", "A20260064129 § 25", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260079429_0 : List ExtParaRef := [⟨"§ 24", "A20260079429", "66 a", 0⟩, ⟨"§ 26, stk. 1", "A20260079429", "66 a", 1⟩]
def expectedExtFaults_A20260079429_0 : List ParaFault := []
theorem ext_verified_A20260079429_0 : checkExtParaRefsTo DkLaw.D.A20260079429.law extRefs_A20260079429_0 = expectedExtFaults_A20260079429_0 := by decide +kernel

end DkLaw.C.A20210163229
