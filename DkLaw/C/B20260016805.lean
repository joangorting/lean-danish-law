import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20260054429
import DkLaw.D.B20200169905
import DkLaw.D.B20260089105

namespace DkLaw.C.B20260016805
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 49, stk. 5", "A20140045929", "5", 1⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 2", "A20260054429", "5", 0⟩, ⟨"§ 2", "A20260054429", "69", 2⟩, ⟨"§ 2", "A20260054429", "67", 0⟩, ⟨"§ 3, stk. 1", "A20260054429", "69", 1⟩, ⟨"§ 4, stk. 2", "A20260054429", "19", 0⟩, ⟨"§ 23", "A20260054429", "72 d", 1⟩, ⟨"§ 27, stk. 1", "A20260054429", "20", 1⟩, ⟨"§ 27, stk. 3", "A20260054429", "20", 1⟩, ⟨"§ 29, stk. 3", "A20260054429", "22", 5⟩, ⟨"§ 50, stk. 1", "A20260054429", "69 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260054429", "69", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "69", 6⟩, ⟨"Indledning (hjemmel)", "A20260054429", "69", 8⟩, ⟨"Indledning (hjemmel)", "A20260054429", "78", 6⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "90", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

def extRefs_B20200169905_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "B20200169905", "18", 0⟩, ⟨"§ 3, stk. 3", "B20200169905", "18", 0⟩]
def expectedExtFaults_B20200169905_0 : List ParaFault := []
theorem ext_verified_B20200169905_0 : checkExtParaRefsTo DkLaw.D.B20200169905.law extRefs_B20200169905_0 = expectedExtFaults_B20200169905_0 := by decide +kernel

def extRefs_B20260089105_0 : List ExtParaRef := [⟨"§ 58, stk. 8", "B20260089105", "32", 0⟩]
def expectedExtFaults_B20260089105_0 : List ParaFault := []
theorem ext_verified_B20260089105_0 : checkExtParaRefsTo DkLaw.D.B20260089105.law extRefs_B20260089105_0 = expectedExtFaults_B20260089105_0 := by decide +kernel

end DkLaw.C.B20260016805
