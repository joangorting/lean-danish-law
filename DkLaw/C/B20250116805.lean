import DkLaw.Basic
import DkLaw.D.A20240103629
import DkLaw.D.A20250128629
import DkLaw.D.A20260042829
import DkLaw.D.A20260046529

namespace DkLaw.C.B20250116805
open DkLaw

def extRefs_A20240103629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240103629", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "6", 3⟩, ⟨"Indledning (hjemmel)", "A20240103629", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20240103629", "21 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240103629", "21 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240103629", "22", 2⟩]
def expectedExtFaults_A20240103629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240103629 § 21 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240103629 § 21 a", "missing_para"⟩]
theorem ext_verified_A20240103629_0 : checkExtParaRefsTo DkLaw.D.A20240103629.law extRefs_A20240103629_0 = expectedExtFaults_A20240103629_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 2", "A20250128629", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20250128629", "7 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250128629", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20250128629", "50", 1⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

def extRefs_A20260042829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260042829", "9", 2⟩]
def expectedExtFaults_A20260042829_0 : List ParaFault := []
theorem ext_verified_A20260042829_0 : checkExtParaRefsTo DkLaw.D.A20260042829.law extRefs_A20260042829_0 = expectedExtFaults_A20260042829_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 2", "A20260046529", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20260046529", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260046529", "23 d", 3⟩, ⟨"Indledning (hjemmel)", "A20260046529", "23 p", 1⟩, ⟨"Indledning (hjemmel)", "A20260046529", "28 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260046529", "34", 2⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

end DkLaw.C.B20250116805
