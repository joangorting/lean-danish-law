import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20170003429
import DkLaw.D.A20200011429
import DkLaw.D.A20200011529
import DkLaw.D.B20230098905

namespace DkLaw.C.B20230007405
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 12, stk. 3", "A20140043329", "19", 0⟩, ⟨"§ 12, stk. 4", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20170003429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170003429", "16", 1⟩, ⟨"Indledning (hjemmel)", "A20170003429", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20170003429", "16", 3⟩]
def expectedExtFaults_A20170003429_0 : List ParaFault := []
theorem ext_verified_A20170003429_0 : checkExtParaRefsTo DkLaw.D.A20170003429.law extRefs_A20170003429_0 = expectedExtFaults_A20170003429_0 := by decide +kernel

def extRefs_A20200011429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200011429", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20200011429", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20200011429", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "13", 3⟩]
def expectedExtFaults_A20200011429_0 : List ParaFault := []
theorem ext_verified_A20200011429_0 : checkExtParaRefsTo DkLaw.D.A20200011429.law extRefs_A20200011429_0 = expectedExtFaults_A20200011429_0 := by decide +kernel

def extRefs_A20200011529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200011529", "1 a", 1⟩, ⟨"Indledning (hjemmel)", "A20200011529", "1 a", 2⟩]
def expectedExtFaults_A20200011529_0 : List ParaFault := []
theorem ext_verified_A20200011529_0 : checkExtParaRefsTo DkLaw.D.A20200011529.law extRefs_A20200011529_0 = expectedExtFaults_A20200011529_0 := by decide +kernel

def extRefs_B20230098905_0 : List ExtParaRef := [⟨"§ 5", "B20230098905", "13", 0⟩]
def expectedExtFaults_B20230098905_0 : List ParaFault := []
theorem ext_verified_B20230098905_0 : checkExtParaRefsTo DkLaw.D.B20230098905.law extRefs_B20230098905_0 = expectedExtFaults_B20230098905_0 := by decide +kernel

end DkLaw.C.B20230007405
