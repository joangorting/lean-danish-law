import DkLaw.Basic
import DkLaw.D.A20170013630
import DkLaw.D.A20170038030
import DkLaw.D.A20170074629
import DkLaw.D.A20220056430

namespace DkLaw.C.B20250048505
open DkLaw

def extRefs_A20170013630_0 : List ExtParaRef := [⟨"§ 4", "A20170013630", "3", 2⟩, ⟨"§ 4", "A20170013630", "7", 1⟩, ⟨"§ 4", "A20170013630", "7", 2⟩, ⟨"§ 4", "A20170013630", "8", 1⟩, ⟨"§ 4", "A20170013630", "14", 2⟩, ⟨"§ 4", "A20170013630", "14", 3⟩, ⟨"§ 4", "A20170013630", "14", 4⟩, ⟨"§ 4", "A20170013630", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20170013630", "19", 1⟩]
def expectedExtFaults_A20170013630_0 : List ParaFault := []
theorem ext_verified_A20170013630_0 : checkExtParaRefsTo DkLaw.D.A20170013630.law extRefs_A20170013630_0 = expectedExtFaults_A20170013630_0 := by decide +kernel

def extRefs_A20170038030_0 : List ExtParaRef := [⟨"§ 1", "A20170038030", "8", 1⟩, ⟨"§ 1", "A20170038030", "8", 3⟩, ⟨"§ 1", "A20170038030", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20170038030", "18", 1⟩]
def expectedExtFaults_A20170038030_0 : List ParaFault := []
theorem ext_verified_A20170038030_0 : checkExtParaRefsTo DkLaw.D.A20170038030.law extRefs_A20170038030_0 = expectedExtFaults_A20170038030_0 := by decide +kernel

def extRefs_A20170074629_0 : List ExtParaRef := [⟨"§ 2", "A20170074629", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20170074629", "11", 0⟩]
def expectedExtFaults_A20170074629_0 : List ParaFault := []
theorem ext_verified_A20170074629_0 : checkExtParaRefsTo DkLaw.D.A20170074629.law extRefs_A20170074629_0 = expectedExtFaults_A20170074629_0 := by decide +kernel

def extRefs_A20220056430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220056430", "26", 1⟩]
def expectedExtFaults_A20220056430_0 : List ParaFault := []
theorem ext_verified_A20220056430_0 : checkExtParaRefsTo DkLaw.D.A20220056430.law extRefs_A20220056430_0 = expectedExtFaults_A20220056430_0 := by decide +kernel

end DkLaw.C.B20250048505
