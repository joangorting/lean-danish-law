import DkLaw.Basic
import DkLaw.D.A20140101829
import DkLaw.D.A20250037029
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260011829

namespace DkLaw.C.A20230017929
open DkLaw

def extRefs_A20140101829_0 : List ExtParaRef := [⟨"§ 7, stk. 6", "A20140101829", "9", 0⟩]
def expectedExtFaults_A20140101829_0 : List ParaFault := []
theorem ext_verified_A20140101829_0 : checkExtParaRefsTo DkLaw.D.A20140101829.law extRefs_A20140101829_0 = expectedExtFaults_A20140101829_0 := by decide +kernel

def extRefs_A20250037029_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20250037029", "10 a", 2⟩]
def expectedExtFaults_A20250037029_0 : List ParaFault := []
theorem ext_verified_A20250037029_0 : checkExtParaRefsTo DkLaw.D.A20250037029.law extRefs_A20250037029_0 = expectedExtFaults_A20250037029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 20, stk. 5", "A20250129429", "7", 0⟩, ⟨"§ 20, stk. 5", "A20250129429", "10", 0⟩, ⟨"§ 20, stk. 5", "A20250129429", "10 b", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 21, stk. 2", "A20250129829", "832", 2⟩, ⟨"§ 21, stk. 2", "A20250129829", "832", 3⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20260011829", "2", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.A20230017929
