import DkLaw.Basic
import DkLaw.D.A20210068629
import DkLaw.D.A20230101029

namespace DkLaw.C.B20210201705
open DkLaw

def extRefs_A20210068629_0 : List ExtParaRef := [⟨"§ 2", "A20210068629", "2", 1⟩, ⟨"§ 2", "A20210068629", "2", 2⟩, ⟨"§ 2", "A20210068629", "7", 2⟩, ⟨"§ 2", "A20210068629", "7", 3⟩, ⟨"§ 2", "A20210068629", "7", 4⟩, ⟨"§ 2", "A20210068629", "3", 1⟩, ⟨"§ 3", "A20210068629", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20210068629", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20210068629", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20210068629", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20210068629", "5", 7⟩, ⟨"Indledning (hjemmel)", "A20210068629", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20210068629", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20210068629", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20210068629", "7", 4⟩, ⟨"Indledning (hjemmel)", "A20210068629", "11", 1⟩]
def expectedExtFaults_A20210068629_0 : List ParaFault := []
theorem ext_verified_A20210068629_0 : checkExtParaRefsTo DkLaw.D.A20210068629.law extRefs_A20210068629_0 = expectedExtFaults_A20210068629_0 := by decide +kernel

def extRefs_A20230101029_0 : List ExtParaRef := [⟨"§ 7", "A20230101029", "6", 1⟩, ⟨"§ 7", "A20230101029", "6", 2⟩, ⟨"§ 7", "A20230101029", "6", 4⟩]
def expectedExtFaults_A20230101029_0 : List ParaFault := []
theorem ext_verified_A20230101029_0 : checkExtParaRefsTo DkLaw.D.A20230101029.law extRefs_A20230101029_0 = expectedExtFaults_A20230101029_0 := by decide +kernel

end DkLaw.C.B20210201705
