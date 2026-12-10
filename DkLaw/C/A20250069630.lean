import DkLaw.Basic
import DkLaw.D.A20230049429
import DkLaw.D.A20230101029
import DkLaw.D.A20250129429
import DkLaw.D.A20260024629
import DkLaw.D.A20260043229
import DkLaw.D.A20260094029

namespace DkLaw.C.A20250069630
open DkLaw

def extRefs_A20230049429_0 : List ExtParaRef := [⟨"§ 35, stk. 2", "A20230049429", "5 a", 0⟩, ⟨"§ 35, stk. 4", "A20230049429", "1", 7⟩, ⟨"§ 35, stk. 4", "A20230049429", "1", 8⟩, ⟨"§ 35, stk. 4", "A20230049429", "3", 1⟩, ⟨"§ 35, stk. 4", "A20230049429", "3", 5⟩, ⟨"§ 35, stk. 4", "A20230049429", "4", 1⟩, ⟨"§ 35, stk. 4", "A20230049429", "5", 2⟩, ⟨"§ 35, stk. 4", "A20230049429", "12", 6⟩, ⟨"§ 35, stk. 4", "A20230049429", "1", 0⟩, ⟨"§ 35, stk. 4", "A20230049429", "2 a", 0⟩, ⟨"§ 35, stk. 4", "A20230049429", "4", 0⟩, ⟨"§ 35, stk. 4", "A20230049429", "5 c", 0⟩, ⟨"§ 35, stk. 4", "A20230049429", "6 a", 0⟩, ⟨"§ 35, stk. 4", "A20230049429", "6 b", 0⟩]
def expectedExtFaults_A20230049429_0 : List ParaFault := []
theorem ext_verified_A20230049429_0 : checkExtParaRefsTo DkLaw.D.A20230049429.law extRefs_A20230049429_0 = expectedExtFaults_A20230049429_0 := by decide +kernel

def extRefs_A20230101029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20230101029", "3", 1⟩]
def expectedExtFaults_A20230101029_0 : List ParaFault := []
theorem ext_verified_A20230101029_0 : checkExtParaRefsTo DkLaw.D.A20230101029.law extRefs_A20230101029_0 = expectedExtFaults_A20230101029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 23", "A20250129429", "152", 0⟩, ⟨"§ 23", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260024629_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260024629", "5", 0⟩]
def expectedExtFaults_A20260024629_0 : List ParaFault := []
theorem ext_verified_A20260024629_0 : checkExtParaRefsTo DkLaw.D.A20260024629.law extRefs_A20260024629_0 = expectedExtFaults_A20260024629_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 19, stk. 2", "A20260043229", "333", 1⟩, ⟨"§ 19, stk. 2", "A20260043229", "333 m", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260094029_0 : List ExtParaRef := [⟨"§ 31, stk. 7", "A20260094029", "7", 1⟩]
def expectedExtFaults_A20260094029_0 : List ParaFault := []
theorem ext_verified_A20260094029_0 : checkExtParaRefsTo DkLaw.D.A20260094029.law extRefs_A20260094029_0 = expectedExtFaults_A20260094029_0 := by decide +kernel

end DkLaw.C.A20250069630
