import DkLaw.Basic
import DkLaw.D.A20170013630
import DkLaw.D.A20170038030
import DkLaw.D.A20250033129
import DkLaw.D.A20260024629

namespace DkLaw.C.B20180027105
open DkLaw

def extRefs_A20170013630_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20170013630", "3", 1⟩, ⟨"§ 3, stk. 2", "A20170013630", "3", 2⟩, ⟨"§ 4, stk. 1", "A20170013630", "4", 0⟩, ⟨"§ 4, stk. 5", "A20170013630", "4", 0⟩, ⟨"§ 6, stk. 1", "A20170013630", "3", 3⟩, ⟨"§ 16, stk. 1", "A20170013630", "4", 1⟩, ⟨"§ 16, stk. 1", "A20170013630", "4", 2⟩, ⟨"§ 16, stk. 1", "A20170013630", "4", 4⟩, ⟨"§ 16, stk. 1", "A20170013630", "4", 3⟩, ⟨"§ 25", "A20170013630", "7", 3⟩, ⟨"§ 26, stk. 2", "A20170013630", "7", 2⟩, ⟨"§ 47, stk. 1", "A20170013630", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20170013630", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20170013630", "5", 3⟩, ⟨"Indledning (hjemmel)", "A20170013630", "7", 6⟩, ⟨"Indledning (hjemmel)", "A20170013630", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20170013630", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20170013630", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20170013630", "14", 6⟩]
def expectedExtFaults_A20170013630_0 : List ParaFault := []
theorem ext_verified_A20170013630_0 : checkExtParaRefsTo DkLaw.D.A20170013630.law extRefs_A20170013630_0 = expectedExtFaults_A20170013630_0 := by decide +kernel

def extRefs_A20170038030_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170038030", "10", 3⟩]
def expectedExtFaults_A20170038030_0 : List ParaFault := []
theorem ext_verified_A20170038030_0 : checkExtParaRefsTo DkLaw.D.A20170038030.law extRefs_A20170038030_0 = expectedExtFaults_A20170038030_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 30, stk. 1", "A20250033129", "5", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260024629_0 : List ExtParaRef := [⟨"§ 29, stk. 2", "A20260024629", "4", 0⟩, ⟨"§ 30, stk. 1", "A20260024629", "4", 0⟩, ⟨"§ 30, stk. 1", "A20260024629", "3", 0⟩, ⟨"§ 32, stk. 2", "A20260024629", "4", 0⟩, ⟨"§ 33, stk. 2", "A20260024629", "4", 0⟩, ⟨"§ 34, stk. 2", "A20260024629", "4", 0⟩]
def expectedExtFaults_A20260024629_0 : List ParaFault := []
theorem ext_verified_A20260024629_0 : checkExtParaRefsTo DkLaw.D.A20260024629.law extRefs_A20260024629_0 = expectedExtFaults_A20260024629_0 := by decide +kernel

end DkLaw.C.B20180027105
