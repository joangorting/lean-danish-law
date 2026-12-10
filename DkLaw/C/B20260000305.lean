import DkLaw.Basic
import DkLaw.D.A20010024730
import DkLaw.D.A20260036629
import DkLaw.D.A20260038229
import DkLaw.D.A20260038829
import DkLaw.D.A20260044029
import DkLaw.D.A20260062429
import DkLaw.D.B20190052705

namespace DkLaw.C.B20260000305
open DkLaw

def extRefs_A20010024730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20010024730", "1", 0⟩]
def expectedExtFaults_A20010024730_0 : List ParaFault := []
theorem ext_verified_A20010024730_0 : checkExtParaRefsTo DkLaw.D.A20010024730.law extRefs_A20010024730_0 = expectedExtFaults_A20010024730_0 := by decide +kernel

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260036629", "54", 4⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260038229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038229", "4", 6⟩, ⟨"Indledning (hjemmel)", "A20260038229", "14", 4⟩, ⟨"Indledning (hjemmel)", "A20260038229", "18", 7⟩, ⟨"Indledning (hjemmel)", "A20260038229", "19", 5⟩]
def expectedExtFaults_A20260038229_0 : List ParaFault := []
theorem ext_verified_A20260038229_0 : checkExtParaRefsTo DkLaw.D.A20260038229.law extRefs_A20260038229_0 = expectedExtFaults_A20260038229_0 := by decide +kernel

def extRefs_A20260038829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260038829", "27", 0⟩]
def expectedExtFaults_A20260038829_0 : List ParaFault := []
theorem ext_verified_A20260038829_0 : checkExtParaRefsTo DkLaw.D.A20260038829.law extRefs_A20260038829_0 = expectedExtFaults_A20260038829_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044029", "31", 4⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

def extRefs_A20260062429_0 : List ExtParaRef := [⟨"§ 42, stk. 3", "A20260062429", "21", 5⟩, ⟨"§ 42, stk. 3", "A20260062429", "46", 1⟩, ⟨"§ 44, stk. 1", "A20260062429", "56", 0⟩, ⟨"§ 44, stk. 1", "A20260062429", "57", 0⟩, ⟨"Indledning (hjemmel)", "A20260062429", "52", 0⟩, ⟨"Indledning (hjemmel)", "A20260062429", "53", 2⟩, ⟨"Indledning (hjemmel)", "A20260062429", "72", 2⟩]
def expectedExtFaults_A20260062429_0 : List ParaFault := []
theorem ext_verified_A20260062429_0 : checkExtParaRefsTo DkLaw.D.A20260062429.law extRefs_A20260062429_0 = expectedExtFaults_A20260062429_0 := by decide +kernel

def extRefs_B20190052705_0 : List ExtParaRef := [⟨"§ 57, stk. 3", "B20190052705", "2", 2⟩]
def expectedExtFaults_B20190052705_0 : List ParaFault := []
theorem ext_verified_B20190052705_0 : checkExtParaRefsTo DkLaw.D.B20190052705.law extRefs_B20190052705_0 = expectedExtFaults_B20190052705_0 := by decide +kernel

end DkLaw.C.B20260000305
