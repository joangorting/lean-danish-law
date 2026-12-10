import DkLaw.Basic
import DkLaw.D.A20250020729
import DkLaw.D.A20250044729
import DkLaw.D.A20250122829
import DkLaw.D.A20260098429

namespace DkLaw.C.B20140100305
open DkLaw

def extRefs_A20250020729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250020729", "3", 2⟩]
def expectedExtFaults_A20250020729_0 : List ParaFault := []
theorem ext_verified_A20250020729_0 : checkExtParaRefsTo DkLaw.D.A20250020729.law extRefs_A20250020729_0 = expectedExtFaults_A20250020729_0 := by decide +kernel

def extRefs_A20250044729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250044729", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20250044729", "13", 2⟩]
def expectedExtFaults_A20250044729_0 : List ParaFault := []
theorem ext_verified_A20250044729_0 : checkExtParaRefsTo DkLaw.D.A20250044729.law extRefs_A20250044729_0 = expectedExtFaults_A20250044729_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250122829", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 4⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098429", "12", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.B20140100305
