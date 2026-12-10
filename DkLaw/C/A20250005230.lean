import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20210143630
import DkLaw.D.A20250020629
import DkLaw.D.A20250129429
import DkLaw.D.A20260040229
import DkLaw.D.A20260043229

namespace DkLaw.C.A20250005230
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 48, stk. 2", "A20140043329", "8", 1⟩, ⟨"§ 48, stk. 2", "A20140043329", "21", 1⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20210143630_0 : List ExtParaRef := [⟨"§ 7, stk. 3", "A20210143630", "2", 0⟩]
def expectedExtFaults_A20210143630_0 : List ParaFault := []
theorem ext_verified_A20210143630_0 : checkExtParaRefsTo DkLaw.D.A20210143630.law extRefs_A20210143630_0 = expectedExtFaults_A20210143630_0 := by decide +kernel

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 20, stk. 1", "A20250020629", "5", 0⟩, ⟨"§ 34", "A20250020629", "32 a", 0⟩, ⟨"§ 43, stk. 1", "A20250020629", "43", 1⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 11, stk. 3", "A20250129429", "78", 2⟩, ⟨"§ 13, stk. 1", "A20250129429", "79", 0⟩, ⟨"§ 18, stk. 1", "A20250129429", "79", 0⟩, ⟨"§ 32, stk. 1", "A20250129429", "144", 0⟩, ⟨"§ 32, stk. 1", "A20250129429", "150", 0⟩, ⟨"§ 32, stk. 1", "A20250129429", "152 f", 0⟩, ⟨"§ 32, stk. 1", "A20250129429", "155", 0⟩, ⟨"§ 32, stk. 1", "A20250129429", "157", 0⟩, ⟨"§ 32, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 32, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 32, stk. 2", "A20250129429", "152 e", 0⟩, ⟨"§ 52, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 52, stk. 1", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 66, stk. 5", "A20260040229", "7", 2⟩, ⟨"§ 66, stk. 5", "A20260040229", "7", 1⟩, ⟨"§ 66, stk. 5", "A20260040229", "99 a", 0⟩, ⟨"§ 66, stk. 6", "A20260040229", "7", 2⟩, ⟨"§ 66, stk. 6", "A20260040229", "7", 1⟩, ⟨"§ 66, stk. 6", "A20260040229", "99 a", 0⟩, ⟨"§ 66, stk. 7", "A20260040229", "99 a", 0⟩, ⟨"§ 66, stk. 9", "A20260040229", "99 a", 4⟩, ⟨"§ 66, stk. 9", "A20260040229", "99 a", 1⟩, ⟨"§ 66, stk. 10", "A20260040229", "99 a", 1⟩, ⟨"§ 66, stk. 10", "A20260040229", "7", 2⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 2", "A20260043229", "5", 1⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.A20250005230
