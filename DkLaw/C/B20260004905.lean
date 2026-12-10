import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20140043329
import DkLaw.D.A20230019230

namespace DkLaw.C.B20260004905
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 41", "A20120010129", "2", 0⟩, ⟨"§ 41", "A20120010129", "9", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20140043329", "19", 0⟩, ⟨"§ 18, stk. 2", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20230019230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230019230", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20230019230", "11", 0⟩, ⟨"Indledning (hjemmel)", "A20230019230", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20230019230", "17", 5⟩, ⟨"Indledning (hjemmel)", "A20230019230", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20230019230", "19", 2⟩]
def expectedExtFaults_A20230019230_0 : List ParaFault := []
theorem ext_verified_A20230019230_0 : checkExtParaRefsTo DkLaw.D.A20230019230.law extRefs_A20230019230_0 = expectedExtFaults_A20230019230_0 := by decide +kernel

end DkLaw.C.B20260004905
