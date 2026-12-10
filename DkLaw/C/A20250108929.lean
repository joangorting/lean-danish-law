import DkLaw.Basic
import DkLaw.D.A20190112129
import DkLaw.D.A20240001229
import DkLaw.D.A20250117629
import DkLaw.D.A20250122829
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260098429

namespace DkLaw.C.A20250108929
open DkLaw

def extRefs_A20190112129_0 : List ExtParaRef := [⟨"§ 56, stk. 2", "A20190112129", "5", 4⟩]
def expectedExtFaults_A20190112129_0 : List ParaFault := []
theorem ext_verified_A20190112129_0 : checkExtParaRefsTo DkLaw.D.A20190112129.law extRefs_A20190112129_0 = expectedExtFaults_A20190112129_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 69, stk. 1", "A20240001229", "31", 1⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20250117629_0 : List ExtParaRef := [⟨"§ 68, stk. 3", "A20250117629", "4", 2⟩]
def expectedExtFaults_A20250117629_0 : List ParaFault := []
theorem ext_verified_A20250117629_0 : checkExtParaRefsTo DkLaw.D.A20250117629.law extRefs_A20250117629_0 = expectedExtFaults_A20250117629_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 57, stk. 2", "A20250122829", "26", 1⟩, ⟨"§ 57, stk. 2", "A20250122829", "26", 2⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 61, stk. 1", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 65, stk. 2", "A20250129829", "834", 0⟩, ⟨"§ 67", "A20250129829", "752", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 25, stk. 8", "A20260098429", "31 a", 0⟩, ⟨"§ 68, stk. 1", "A20260098429", "31", 0⟩, ⟨"§ 68, stk. 1", "A20260098429", "31 a", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20250108929
