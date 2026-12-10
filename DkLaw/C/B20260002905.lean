import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20250129429
import DkLaw.D.A20260080829
import DkLaw.D.A20260102429
import DkLaw.D.B20230121605
import DkLaw.D.B20230121805
import DkLaw.D.B20260003905

namespace DkLaw.C.B20260002905
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240028029", "182", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 6, stk. 4", "A20250129429", "101 a", 1⟩, ⟨"§ 6, stk. 4", "A20250129429", "114 c", 3⟩, ⟨"§ 6, stk. 4", "A20250129429", "114 d", 0⟩, ⟨"§ 6, stk. 4", "A20250129429", "114 e", 0⟩, ⟨"§ 6, stk. 4", "A20250129429", "114 g", 0⟩, ⟨"§ 6, stk. 4", "A20250129429", "114 j", 1⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260080829", "46", 7⟩, ⟨"Indledning (hjemmel)", "A20260080829", "65 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260080829", "85 e", 5⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260102429_0 : List ExtParaRef := [⟨"§ 6, stk. 4", "A20260102429", "2", 1⟩, ⟨"§ 6, stk. 4", "A20260102429", "2 b", 1⟩]
def expectedExtFaults_A20260102429_0 : List ParaFault := []
theorem ext_verified_A20260102429_0 : checkExtParaRefsTo DkLaw.D.A20260102429.law extRefs_A20260102429_0 = expectedExtFaults_A20260102429_0 := by decide +kernel

def extRefs_B20230121605_0 : List ExtParaRef := [⟨"§ 20, stk. 1", "B20230121605", "145", 1⟩, ⟨"§ 20, stk. 1", "B20230121605", "146", 0⟩, ⟨"§ 20, stk. 1", "B20230121605", "149", 0⟩, ⟨"§ 20, stk. 1", "B20230121605", "151", 0⟩, ⟨"§ 20, stk. 1", "B20230121605", "153", 0⟩]
def expectedExtFaults_B20230121605_0 : List ParaFault := []
theorem ext_verified_B20230121605_0 : checkExtParaRefsTo DkLaw.D.B20230121605.law extRefs_B20230121605_0 = expectedExtFaults_B20230121605_0 := by decide +kernel

def extRefs_B20230121805_0 : List ExtParaRef := [⟨"§ 20, stk. 2", "B20230121805", "15", 0⟩]
def expectedExtFaults_B20230121805_0 : List ParaFault := []
theorem ext_verified_B20230121805_0 : checkExtParaRefsTo DkLaw.D.B20230121805.law extRefs_B20230121805_0 = expectedExtFaults_B20230121805_0 := by decide +kernel

def extRefs_B20260003905_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "B20260003905", "9", 0⟩, ⟨"§ 24, stk. 1", "B20260003905", "11", 3⟩, ⟨"§ 24, stk. 2", "B20260003905", "11", 7⟩, ⟨"§ 24, stk. 2", "B20260003905", "12", 0⟩]
def expectedExtFaults_B20260003905_0 : List ParaFault := []
theorem ext_verified_B20260003905_0 : checkExtParaRefsTo DkLaw.D.B20260003905.law extRefs_B20260003905_0 = expectedExtFaults_B20260003905_0 := by decide +kernel

end DkLaw.C.B20260002905
