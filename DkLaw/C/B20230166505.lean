import DkLaw.Basic
import DkLaw.D.A20240020929
import DkLaw.D.A20240124429
import DkLaw.D.A20250122129
import DkLaw.D.A20260020629
import DkLaw.D.A20260079329
import DkLaw.D.A20260080829
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230166505
open DkLaw

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240020929", "46", 1⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20240124429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240124429", "9", 1⟩, ⟨"§ 5, stk. 7", "A20240124429", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20240124429", "9", 10⟩, ⟨"Indledning (hjemmel)", "A20240124429", "9", 11⟩]
def expectedExtFaults_A20240124429_0 : List ParaFault := []
theorem ext_verified_A20240124429_0 : checkExtParaRefsTo DkLaw.D.A20240124429.law extRefs_A20240124429_0 = expectedExtFaults_A20240124429_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250122129", "66", 3⟩, ⟨"§ 5, stk. 4", "A20250122129", "65", 3⟩, ⟨"Indledning (hjemmel)", "A20250122129", "66", 14⟩, ⟨"Indledning (hjemmel)", "A20250122129", "66", 15⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 5, stk. 5", "A20260020629", "44", 3⟩, ⟨"Indledning (hjemmel)", "A20260020629", "45", 14⟩, ⟨"Indledning (hjemmel)", "A20260020629", "45", 15⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260079329", "80 a", 3⟩, ⟨"§ 5, stk. 6", "A20260079329", "69 j", 0⟩, ⟨"Indledning (hjemmel)", "A20260079329", "80 a", 14⟩, ⟨"Indledning (hjemmel)", "A20260079329", "80 a", 15⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260080829", "85 c", 12⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20260097629", "15", 0⟩, ⟨"§ 13", "A20260097629", "28", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230166505
