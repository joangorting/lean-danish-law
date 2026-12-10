import DkLaw.Basic
import DkLaw.D.A20120035430
import DkLaw.D.A20140043329
import DkLaw.D.A20200014529
import DkLaw.D.A20250129429

namespace DkLaw.C.B20130135905
open DkLaw

def extRefs_A20120035430_0 : List ExtParaRef := [⟨"§ 1", "A20120035430", "5", 1⟩, ⟨"§ 2, stk. 1", "A20120035430", "14", 1⟩, ⟨"§ 2, stk. 1", "A20120035430", "14", 2⟩, ⟨"§ 2, stk. 1", "A20120035430", "14", 3⟩, ⟨"§ 2, stk. 1", "A20120035430", "14", 5⟩, ⟨"§ 2, stk. 3", "A20120035430", "14", 1⟩, ⟨"§ 2, stk. 3", "A20120035430", "14", 2⟩, ⟨"§ 2, stk. 3", "A20120035430", "14", 3⟩, ⟨"§ 2, stk. 4", "A20120035430", "14", 1⟩, ⟨"§ 2, stk. 4", "A20120035430", "14", 5⟩, ⟨"§ 3, stk. 2", "A20120035430", "14", 1⟩, ⟨"§ 3, stk. 2", "A20120035430", "14", 2⟩, ⟨"§ 3, stk. 2", "A20120035430", "14", 3⟩, ⟨"§ 3, stk. 2", "A20120035430", "14", 5⟩, ⟨"§ 4", "A20120035430", "14", 1⟩, ⟨"§ 4", "A20120035430", "14", 5⟩, ⟨"§ 5", "A20120035430", "14", 1⟩, ⟨"§ 8", "A20120035430", "15", 1⟩, ⟨"§ 8", "A20120035430", "15", 2⟩, ⟨"§ 8", "A20120035430", "15", 3⟩, ⟨"§ 9, stk. 1", "A20120035430", "10", 1⟩, ⟨"§ 9, stk. 1", "A20120035430", "10", 5⟩, ⟨"§ 9, stk. 2", "A20120035430", "10", 3⟩, ⟨"§ 9, stk. 2", "A20120035430", "10", 5⟩, ⟨"§ 10, stk. 1", "A20120035430", "10", 1⟩, ⟨"§ 10, stk. 1", "A20120035430", "10", 3⟩, ⟨"§ 11", "A20120035430", "10", 1⟩, ⟨"§ 11", "A20120035430", "10", 3⟩]
def expectedExtFaults_A20120035430_0 : List ParaFault := []
theorem ext_verified_A20120035430_0 : checkExtParaRefsTo DkLaw.D.A20120035430.law extRefs_A20120035430_0 = expectedExtFaults_A20120035430_0 := by decide +kernel

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 16", "A20140043329", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20140043329", "1", 3⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 18", "A20200014529", "5", 0⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 16", "A20250129429", "152", 0⟩, ⟨"§ 16", "A20250129429", "152 c", 0⟩, ⟨"§ 16", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20130135905
