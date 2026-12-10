import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20220087130
import DkLaw.D.A20260043229

namespace DkLaw.C.B20260084605
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20140045929", "5", 0⟩, ⟨"§ 9, stk. 4", "A20140045929", "5", 0⟩, ⟨"§ 9, stk. 5", "A20140045929", "5", 0⟩, ⟨"§ 9, stk. 6", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20220087130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220087130", "10", 1⟩]
def expectedExtFaults_A20220087130_0 : List ParaFault := []
theorem ext_verified_A20220087130_0 : checkExtParaRefsTo DkLaw.D.A20220087130.law extRefs_A20220087130_0 = expectedExtFaults_A20220087130_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 2", "A20260043229", "7", 0⟩, ⟨"§ 2", "A20260043229", "8", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20260084605
