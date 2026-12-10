import DkLaw.Basic
import DkLaw.D.A20220034130
import DkLaw.D.A20250125429
import DkLaw.D.A20260024229
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260089629
import DkLaw.D.B20250155905

namespace DkLaw.C.B20260051905
open DkLaw

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 10, stk. 4", "A20220034130", "43", 0⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20250125429", "93", 0⟩, ⟨"§ 7, stk. 1", "A20250125429", "95", 0⟩, ⟨"§ 10, stk. 4", "A20250125429", "42", 0⟩, ⟨"§ 10, stk. 4", "A20250125429", "47 a", 0⟩, ⟨"§ 10, stk. 4", "A20250125429", "12", 0⟩, ⟨"§ 10, stk. 4", "A20250125429", "14", 0⟩, ⟨"§ 10, stk. 4", "A20250125429", "15 a", 0⟩, ⟨"§ 10, stk. 4", "A20250125429", "36", 2⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := []
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

def extRefs_A20260024229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260024229", "4", 1⟩, ⟨"§ 4, stk. 1", "A20260024229", "4", 1⟩, ⟨"§ 4, stk. 3", "A20260024229", "2", 0⟩, ⟨"§ 4, stk. 4", "A20260024229", "5", 0⟩, ⟨"§ 5, stk. 1", "A20260024229", "4", 1⟩, ⟨"§ 7, stk. 1", "A20260024229", "5", 10⟩, ⟨"§ 7, stk. 1", "A20260024229", "5", 11⟩, ⟨"§ 7, stk. 2", "A20260024229", "5", 10⟩, ⟨"§ 7, stk. 2", "A20260024229", "4", 1⟩, ⟨"§ 7, stk. 2", "A20260024229", "19", 0⟩, ⟨"§ 7, stk. 3", "A20260024229", "19", 2⟩, ⟨"§ 11, stk. 1", "A20260024229", "4", 1⟩, ⟨"§ 11, stk. 5", "A20260024229", "5", 0⟩, ⟨"§ 14", "A20260024229", "5", 11⟩, ⟨"Indledning (hjemmel)", "A20260024229", "21", 0⟩, ⟨"Indledning (hjemmel)", "A20260024229", "22", 3⟩]
def expectedExtFaults_A20260024229_0 : List ParaFault := []
theorem ext_verified_A20260024229_0 : checkExtParaRefsTo DkLaw.D.A20260024229.law extRefs_A20260024229_0 = expectedExtFaults_A20260024229_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260064129", "14", 1⟩, ⟨"§ 3, stk. 1", "A20260064129", "101", 0⟩, ⟨"§ 3, stk. 1", "A20260064129", "101 a", 0⟩, ⟨"§ 3, stk. 1", "A20260064129", "103", 0⟩, ⟨"§ 3, stk. 1", "A20260064129", "104", 0⟩, ⟨"§ 3, stk. 1", "A20260064129", "107", 0⟩, ⟨"§ 3, stk. 1", "A20260064129", "110", 0⟩, ⟨"§ 3, stk. 3", "A20260064129", "85", 0⟩, ⟨"§ 5, stk. 4", "A20260064129", "5", 7⟩, ⟨"§ 5, stk. 4", "A20260064129", "148 a", 3⟩, ⟨"§ 9, stk. 2", "A20260064129", "5", 7⟩, ⟨"§ 9, stk. 2", "A20260064129", "148 a", 1⟩, ⟨"§ 9, stk. 2", "A20260064129", "148 a", 3⟩, ⟨"§ 10, stk. 1", "A20260064129", "174", 0⟩, ⟨"§ 10, stk. 2", "A20260064129", "109", 0⟩, ⟨"§ 10, stk. 2", "A20260064129", "110", 0⟩, ⟨"§ 16, stk. 1", "A20260064129", "14", 5⟩, ⟨"§ 17, stk. 1", "A20260064129", "14", 6⟩, ⟨"Indledning (hjemmel)", "A20260064129", "14", 8⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260064229", "164", 0⟩, ⟨"§ 3, stk. 2", "A20260064229", "33", 0⟩, ⟨"§ 3, stk. 2", "A20260064229", "43", 1⟩, ⟨"§ 3, stk. 2", "A20260064229", "83", 0⟩, ⟨"§ 3, stk. 2", "A20260064229", "84", 0⟩, ⟨"§ 5, stk. 3", "A20260064229", "157", 0⟩, ⟨"§ 5, stk. 3", "A20260064229", "158", 0⟩, ⟨"§ 5, stk. 4", "A20260064229", "157", 3⟩, ⟨"§ 5, stk. 4", "A20260064229", "158", 3⟩, ⟨"§ 9, stk. 2", "A20260064229", "157", 1⟩, ⟨"§ 9, stk. 2", "A20260064229", "157", 3⟩, ⟨"§ 9, stk. 2", "A20260064229", "158", 1⟩, ⟨"§ 9, stk. 2", "A20260064229", "158", 3⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260089629", "141", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

def extRefs_B20250155905_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "B20250155905", "2", 0⟩, ⟨"§ 4, stk. 3", "B20250155905", "1", 0⟩, ⟨"§ 7, stk. 2", "B20250155905", "6", 2⟩, ⟨"§ 9, stk. 2", "B20250155905", "1", 0⟩, ⟨"§ 11, stk. 1", "B20250155905", "2", 0⟩, ⟨"§ 11, stk. 2", "B20250155905", "2", 2⟩, ⟨"§ 11, stk. 2", "B20250155905", "2", 3⟩]
def expectedExtFaults_B20250155905_0 : List ParaFault := []
theorem ext_verified_B20250155905_0 : checkExtParaRefsTo DkLaw.D.B20250155905.law extRefs_B20250155905_0 = expectedExtFaults_B20250155905_0 := by decide +kernel

end DkLaw.C.B20260051905
