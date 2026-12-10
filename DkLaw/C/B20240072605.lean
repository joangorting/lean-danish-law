import DkLaw.Basic
import DkLaw.D.A20150187130
import DkLaw.D.A20260044229
import DkLaw.D.B20140054205
import DkLaw.D.B20240072305

namespace DkLaw.C.B20240072605
open DkLaw

def extRefs_A20150187130_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20150187130", "10", 0⟩, ⟨"§ 6, stk. 5", "A20150187130", "12", 0⟩]
def expectedExtFaults_A20150187130_0 : List ParaFault := []
theorem ext_verified_A20150187130_0 : checkExtParaRefsTo DkLaw.D.A20150187130.law extRefs_A20150187130_0 = expectedExtFaults_A20150187130_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044229", "49 p", 2⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_B20140054205_0 : List ExtParaRef := [⟨"§ 29", "B20140054205", "2", 0⟩]
def expectedExtFaults_B20140054205_0 : List ParaFault := []
theorem ext_verified_B20140054205_0 : checkExtParaRefsTo DkLaw.D.B20140054205.law extRefs_B20140054205_0 = expectedExtFaults_B20140054205_0 := by decide +kernel

def extRefs_B20240072305_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "B20240072305", "15", 0⟩, ⟨"§ 1, stk. 4", "B20240072305", "17", 1⟩, ⟨"§ 1, stk. 4", "B20240072305", "23", 0⟩, ⟨"§ 3, stk. 2", "B20240072305", "1", 1⟩, ⟨"§ 7, stk. 1", "B20240072305", "10", 1⟩, ⟨"§ 15, stk. 1", "B20240072305", "10", 1⟩, ⟨"§ 16, stk. 1", "B20240072305", "10", 1⟩]
def expectedExtFaults_B20240072305_0 : List ParaFault := []
theorem ext_verified_B20240072305_0 : checkExtParaRefsTo DkLaw.D.B20240072305.law extRefs_B20240072305_0 = expectedExtFaults_B20240072305_0 := by decide +kernel

end DkLaw.C.B20240072605
