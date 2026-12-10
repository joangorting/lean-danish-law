import DkLaw.Basic
import DkLaw.D.A20190065829
import DkLaw.D.A20190066729
import DkLaw.D.A20190073529
import DkLaw.D.A20250032129
import DkLaw.D.A20250033129
import DkLaw.D.A20260024629
import DkLaw.D.A20260063929

namespace DkLaw.C.B20220124305
open DkLaw

def extRefs_A20190065829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190065829", "15", 2⟩]
def expectedExtFaults_A20190065829_0 : List ParaFault := []
theorem ext_verified_A20190065829_0 : checkExtParaRefsTo DkLaw.D.A20190065829.law extRefs_A20190065829_0 = expectedExtFaults_A20190065829_0 := by decide +kernel

def extRefs_A20190066729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190066729", "1", 0⟩]
def expectedExtFaults_A20190066729_0 : List ParaFault := []
theorem ext_verified_A20190066729_0 : checkExtParaRefsTo DkLaw.D.A20190066729.law extRefs_A20190066729_0 = expectedExtFaults_A20190066729_0 := by decide +kernel

def extRefs_A20190073529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190073529", "17", 2⟩, ⟨"Indledning (hjemmel)", "A20190073529", "17", 5⟩]
def expectedExtFaults_A20190073529_0 : List ParaFault := []
theorem ext_verified_A20190073529_0 : checkExtParaRefsTo DkLaw.D.A20190073529.law extRefs_A20190073529_0 = expectedExtFaults_A20190073529_0 := by decide +kernel

def extRefs_A20250032129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250032129", "18", 3⟩, ⟨"Indledning (hjemmel)", "A20250032129", "19", 3⟩, ⟨"Indledning (hjemmel)", "A20250032129", "19", 4⟩]
def expectedExtFaults_A20250032129_0 : List ParaFault := []
theorem ext_verified_A20250032129_0 : checkExtParaRefsTo DkLaw.D.A20250032129.law extRefs_A20250032129_0 = expectedExtFaults_A20250032129_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250033129", "12", 2⟩, ⟨"Indledning (hjemmel)", "A20250033129", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20250033129", "12", 4⟩, ⟨"Indledning (hjemmel)", "A20250033129", "16", 5⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260024629_0 : List ExtParaRef := [⟨"§ 1", "A20260024629", "3", 0⟩, ⟨"§ 16, stk. 2", "A20260024629", "19", 0⟩, ⟨"§ 16, stk. 3", "A20260024629", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20260024629", "4 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260024629", "4 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260024629", "11", 4⟩, ⟨"Indledning (hjemmel)", "A20260024629", "11", 5⟩, ⟨"Indledning (hjemmel)", "A20260024629", "11", 8⟩, ⟨"Indledning (hjemmel)", "A20260024629", "11 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260024629", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20260024629", "16 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260024629", "18", 5⟩, ⟨"Indledning (hjemmel)", "A20260024629", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20260024629", "22", 3⟩]
def expectedExtFaults_A20260024629_0 : List ParaFault := []
theorem ext_verified_A20260024629_0 : checkExtParaRefsTo DkLaw.D.A20260024629.law extRefs_A20260024629_0 = expectedExtFaults_A20260024629_0 := by decide +kernel

def extRefs_A20260063929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260063929", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20260063929", "13", 3⟩, ⟨"Indledning (hjemmel)", "A20260063929", "13", 4⟩, ⟨"Indledning (hjemmel)", "A20260063929", "15 b", 5⟩]
def expectedExtFaults_A20260063929_0 : List ParaFault := []
theorem ext_verified_A20260063929_0 : checkExtParaRefsTo DkLaw.D.A20260063929.law extRefs_A20260063929_0 = expectedExtFaults_A20260063929_0 := by decide +kernel

end DkLaw.C.B20220124305
